import OrbitProbe
import OrbitRead
open ObeliskDictionary Preservation Geometry Cert_OrbitProbe OrbitRead
namespace LinksOrbit
abbrev a : P 4 := atomProfile 0
abbrev b : P 4 := atomProfile 1
abbrev c : P 4 := atomProfile 2
abbrev d : P 4 := atomProfile 3
local notation "x" => alg_x
local notation "B" => pairD modelD
local infixl:65 " +ₒ " => otherProfile

def U (z : P 4) := run modelD z [a,b,alg_ac]

theorem record : Keeps modelD U :=
  Consequences.every_word modelD modelD_valid.1 modelD_valid.2 [a,b,alg_ac]

theorem native :
    case_step1 = case_start.map U ∧ case_step2 = case_step1.map U ∧
    case_step3 = case_step2.map U ∧ case_step4 = case_step3.map U ∧
    case_changes = case_lifts.map (delta U) ∧ read_half = [0,1] ∧
    read_before = [0,0] ∧ read_after = [1,0] := by
  exact ⟨rfl,rfl,rfl,rfl,rfl,by decide⟩

-- The first four lags are exhaustive for both orbits.
theorem cycle : power U 4 a = a ∧ power U 4 x = x ∧ a +ₒ x = b ∧
    U c = c ∧ delta U x = c := by
  exact ⟨by funext i;revert i;decide,by funext i;revert i;decide,
    by funext i;revert i;decide,by funext i;revert i;decide,by funext i;revert i;decide⟩

theorem repeat_four {t} (h : power U 4 t = t) (i : Nat) :
    power U (i+4) t = power U i t := by
  induction i with
  | zero => exact h
  | succ i ih => exact congrArg U ih

theorem flat : Flat modelD U x a := by
  intro i
  induction i using Nat.strongRecOn with
  | ind i ih =>
    by_cases h : i < 4
    · have small : ∀ j : Fin 4, B x (power U j.val x) = false ∧
          B x (power U j.val a) = B a (power U j.val x) := by decide
      exact small ⟨i,h⟩
    obtain ⟨j,rfl⟩ : ∃ j, i = j+4 := ⟨i-4,by omega⟩
    rw [repeat_four cycle.1,repeat_four cycle.2.1]
    exact ih j (by omega)

-- Every comparison of arbitrary allowed expressions agrees.
theorem cannot_read (p q : Query) :
    B (eval modelD U x a p) (eval modelD U x a q) =
    B (eval modelD U x b p) (eval modelD U x b q) := by
  have f := (OrbitRead.exact modelD modelD_valid.1 U record).mpr flat p q
  rw [cycle.2.2.1] at f
  exact f

-- The orientation of a and b is nevertheless available from the full move.
theorem outside :
    delta U alg_ad = b ∧ delta U alg_xd = a ∧
    B a alg_ad = false ∧ B b alg_xd = true ∧ B a b = true ∧
    B d a = B d b ∧ B d (U a) ≠ B d (U b) := by
  exact ⟨by funext i;revert i;decide,by funext i;revert i;decide,by decide⟩

theorem needs_lift (y : P 4) (e : delta U y = a ∨ delta U y = b) : B y c = true := by
  have k := transport modelD record y x
  rw [cycle.2.2.2.2,← cycle.2.2.2.1,record] at k
  rw [← k]
  rcases e with e|e <;> rw [e] <;> decide

theorem no_lift (z : P 4) (e : B z c = false) (p : Query) :
    B (eval modelD U x z p) c = false := by
  induction p with
  | actor => exact e
  | target => exact show B x c = false by decide
  | plus _ _ i j => rw [eval,Routing.add,i,j];rfl
  | move t i =>
    change B (U (eval modelD U x z t)) c = false
    exact (congrArg (B (U (eval modelD U x z t))) cycle.2.2.2.1.symm).trans
      ((record _ _).trans i)
  | turn _ _ i j =>
    rw [eval,turnProfile]
    split
    · rw [Routing.add,i,j];rfl
    · exact j
  | produce _ _ i j =>
    rw [eval,produceProfile]
    split
    · rw [Routing.add,i,j];rfl
    · decide

end LinksOrbit
#print axioms LinksOrbit.record
#print axioms LinksOrbit.native
#print axioms LinksOrbit.cycle
#print axioms LinksOrbit.repeat_four
#print axioms LinksOrbit.flat
#print axioms LinksOrbit.cannot_read
#print axioms LinksOrbit.outside
#print axioms LinksOrbit.needs_lift
#print axioms LinksOrbit.no_lift
