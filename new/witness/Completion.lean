import ForcedActor
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Visibility OwnState Activity Encounter
namespace Witness
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {S : P n → Prop} {x y a b z w : P n}
local notation "B" => pairD D
local infixl:65 " +ₒ " => otherProfile
local notation "T" => turnProfile D
local notation "F" => produceProfile D
local notation "Z" => (fun _ : Fin n => false)

variable {U V : P n → P n}
def two (x y w : P n) := T y (T x w)

include sym diag
theorem keeps (x y : P n) : Keeps D (two D x y) := by
  intro i j
  unfold two
  rw [Turns.invariant D sym diag,Turns.invariant D sym diag]

omit diag in
theorem determine (u : Keeps D U) (v : Keeps D V) (h : B z a = true)
    (correct : ∀ t, B z t = true → Row D (U t) (V t)) :
    Same D U V := by
  intro t
  cases i : B z t with
  | true => exact correct t i
  | false =>
    have g : B z (a +ₒ t) = true := by rw [Routing.addR,h,i];rfl
    intro r
    have k := correct _ g r
    rw [Geometry.linear D sym u a t r,Geometry.linear D sym v a t r,
        Routing.addR,Routing.addR,correct a h r] at k
    revert k
    cases B r (V a) <;> simp

theorem completion (k : B x y = false) (u : Keeps D U) (h : B (x +ₒ y) a = true)
    (good : ∀ t, B (x +ₒ y) t = true →
      Row D (U t) (if B x t then F x t else F y t)) :
    Same D U (two D x y) := by
  apply determine D sym u (keeps D sym diag x y) h
  intro t g
  rw [two,(choose_hit D sym k g).1]
  exact good t g

-- On witnesses of x+y, adding either x or y gives just two candidates.
omit sym diag in
theorem candidates (w : P n) :
    ((w +ₒ x) +ₒ (x +ₒ y)) = (w +ₒ y) ∧
    ((w +ₒ y) +ₒ (x +ₒ y)) = (w +ₒ x) := by
  exact ⟨delta_pair w x y,by rw [Activity.comm x y,delta_pair]⟩

theorem possibilities (k : B x y = false) (h : B (x +ₒ y) w = true) :
    (two D x y w = w +ₒ x ∨ two D x y w = w +ₒ y) ∧
    B (two D x y w) (x +ₒ y) = true := by
  have g : two D x y w = w +ₒ x ∨ two D x y w = w +ₒ y := by
    rw [two,(choose_hit D sym k h).1]
    split
    · rename_i b
      exact Or.inl (at_hit D b).2
    · rename_i b
      exact Or.inr (at_hit D (by rw [only_one D h,Bool.eq_false_iff.mpr b];rfl)).2
  refine ⟨g,?_⟩
  have f := pairD_symm D sym y x
  rw [pairD_symm D sym _ (x +ₒ y)]
  rcases g with g|g <;> rw [g,Routing.addR,h,Routing.add] <;>
    simp [pairD_self D sym diag,f,k]

-- A single successful case fixes the branch at every other witness
-- if the whole table is preserved and only these two shifts are allowed.
theorem one_success (k : B x y = false) (u : Keeps D U)
    (h : B (x +ₒ y) a = true) (success : B a (U a) = true)
    (menu : ∀ t, B (x +ₒ y) t = true →
      Row D (U t) (t +ₒ x) ∨ Row D (U t) (t +ₒ y)) :
    Same D U (two D x y) := by
  have splitChoice (t) (p : B (x +ₒ y) t = true) :
      Row D (U t) (two D x y t) ∨ Row D (U t) (two D x y t +ₒ (x +ₒ y)) := by
    rcases (possibilities D sym diag k p).1 with e|e
    · rw [e,(candidates (x:=x) (y:=y) t).1]
      exact menu t p
    · rw [e,(candidates (x:=x) (y:=y) t).2]
      exact (menu t p).symm
  have first : Row D (U a) (two D x y a) := by
    rcases splitChoice a h with e|e
    · exact e
    · have j : B a (two D x y a) = true := (trace_bit D sym diag k).trans h
      rw [e a,Routing.addR,j,pairD_symm D sym a,h] at success
      contradiction
  apply determine D sym u (keeps D sym diag x y) h
  intro t p
  rcases splitChoice t p with e|e
  · exact e
  · have g := u a t
    rw [Geometry.side D sym first,e _,Routing.addR,keeps D sym diag x y,
        (possibilities D sym diag k h).2] at g
    cases b : B a t <;> simp [b] at g

end Witness
#print axioms Witness.keeps
#print axioms Witness.determine
#print axioms Witness.completion
#print axioms Witness.candidates
#print axioms Witness.possibilities
#print axioms Witness.one_success
