import AccessibleFutures
import Clique
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
namespace Availability
open Five Activity
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {M : P n → Prop} {r z : P n}
variable {w v : List (P n)} {x y a b : P n}
local notation "B" => pairD D
local notation "T" => turnProfile D
local infixl:65 " +ₒ " => otherProfile
open Tree
-- Conditional obstruction using a computed bit, without changing the grammar.
theorem invariant (Q : P n → Bool)
    (pol : ∀ i j, Q (i +ₒ j) = ((Q i ^^ Q j) ^^ B i j))
    (seed : ∀ i, M i → Q i = true) (built : Built D M z) : Q z = true := by
  obtain ⟨t,f,rfl⟩ := built
  induction t with
  | leaf a => exact seed a f
  | join l s i j => rw [val,pol,i f.1,j f.2.1,f.2.2];rfl

section
open Cert_Clique
def vec (a b c d : Bool) : P 4 := fun i =>
  if i.val = 0 then a else if i.val = 1 then b else if i.val = 2 then c else d
def Q (u : P 4) : Bool :=
  let a := u 0
  let b := u 1
  let c := u 2
  let d := u 3
  ((a ^^ b) ^^ (c ^^ d)) ^^ (((a && b) ^^ (c && d)) ^^ ((a ^^ b) && (c ^^ d)))
def seeds (u : P 4) := ∃ i, u = atomProfile i
theorem as_vec (x : P 4) : vec (x 0) (x 1) (x 2) (x 3) = x := by
  funext i
  match i with
  | ⟨0,_⟩ | ⟨1,_⟩ | ⟨2,_⟩ | ⟨3,_⟩ => rfl

set_option maxHeartbeats 4000000 in
theorem polar (x y : P 4) :
    Q (x +ₒ y) = ((Q x ^^ Q y) ^^ pairD modelD x y) := by
  have test : ∀ a b c d e f g h,
      let u := vec a b c d
      let v := vec e f g h
      Q (u +ₒ v) = ((Q u ^^ Q v) ^^ pairD modelD u v) := by decide
  rw [← as_vec x,← as_vec y]
  exact test _ _ _ _ _ _ _ _

theorem portBits (x) (h : seeds x) : Q x = true := by
  obtain ⟨i,rfl⟩ := h
  revert i;decide

theorem agrees :
    read_hits = [1,1,1,1] ∧ read_quad = [1,1,1,1,1,1,1,1,1,1,0,0] ∧
    Q alg_z = false ∧ Q alg_za = false := by
  exact ⟨by decide,by decide,by decide,by decide⟩

theorem connected_obstruction :
    ¬ Built modelD seeds alg_z ∧ ¬ TraceReading.Avail otherProfile (pairD modelD) seeds alg_z := by
  have no : ¬ Built modelD seeds alg_z := by
    intro h
    have e := invariant modelD Q polar portBits h
    rw [agrees.2.2.1] at e;contradiction
  refine ⟨no,fun k => no ((exact_access modelD modelD_valid.1 modelD_valid.2).mpr ?_)⟩
  exact .inr ⟨k,atomProfile 0,⟨0,rfl⟩,by decide⟩
end

end Availability
#print axioms Availability.invariant
#print axioms Availability.as_vec
#print axioms Availability.polar
#print axioms Availability.portBits
#print axioms Availability.agrees
#print axioms Availability.connected_obstruction
