import TwoChoices
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Visibility OwnState Activity Encounter
open Witness Enact
namespace Deriv
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {x y a b z w : P n} {U V : P n → P n}
local notation "B" => pairD D
local infixl:65 " +ₒ " => otherProfile
local notation "T" => turnProfile D
local notation "F" => produceProfile D
local notation "Z" => (fun _ : Fin n => false)

def Fits (x y : P n) (U : P n → P n) :=
  Keeps D U ∧ Reads D (x +ₒ y) U ∧ ∀ w, Enact.Built x y w (U w)

include sym
theorem constant_label (e : Keeps D U) (r : Reads D z U) (w : P n) :
    B z (U w) = B z w := by
  rw [← r,← r w,Enact.involution D sym e r w (U w),pairD_symm D sym w]

include diag
theorem positive (k : B x y = true) (f : Fits D x y U) :
    Same D U (T (x +ₒ y)) := by
  obtain ⟨e,j,t⟩ := f
  have k' := (pairD_symm D sym y x).trans k
  have p : B (x +ₒ y) x = true := by rw [Routing.add,pairD_self D sym diag,k'];rfl
  have q : B (x +ₒ y) y = true := by rw [Routing.add,pairD_self D sym diag,k];rfl
  have move (v) (h : B (x +ₒ y) v = true) :
      U v = x ∨ U v = y ∨ U v = v +ₒ (x +ₒ y) := by
    have c := (constant_label D sym e j v).trans h
    have r := (j v).trans h
    rcases Enact.either (t v) with a|a
    · rcases a with a|a|a|a
      · rw [a,zero_read] at c; contradiction
      · exact .inl a
      · exact .inr (.inl a)
      · rw [a,pairD_self D sym diag] at c; contradiction
    · have g : B (x +ₒ y) (v +ₒ U v) = false := by rw [Routing.addR,h,c];rfl
      have l : B v (v +ₒ U v) = true := by rw [Routing.addR,pairD_self D sym diag,r];rfl
      rcases a with a|a|a|a
      · rw [a,zero_read] at l; contradiction
      · rw [a,p] at g; contradiction
      · rw [a,q] at g; contradiction
      · right; right; rw [← a,Activity.cancel]
  have sx : U x = y := by
    rcases move x p with g|g|g
    · have h := (j x).trans p
      rw [g,pairD_self D sym diag] at h; contradiction
    · exact g
    · rw [g,Activity.cancel]
  have sy : U y = x := by
    rcases move y q with g|g|g
    · exact g
    · have h := (j y).trans q
      rw [g,pairD_self D sym diag] at h; contradiction
    · rw [g,Activity.comm x y,Activity.cancel]
  apply Witness.determine D sym e (Turns.invariant D sym diag _) p
  intro v h i
  rw [turnProfile,ite_eq_left h]
  rcases move v h with g|g|g
  · have a := Enact.involution D sym e j v i
    rw [g,sx] at a
    rw [g,Routing.addR,← a,Activity.comm x y,← Routing.addR,Activity.cancel]
  · have a := Enact.involution D sym e j v i
    rw [g,sy] at a
    rw [g,Routing.addR,← a,← Routing.addR,Activity.cancel]
  · rw [g]

end Deriv
#print axioms Deriv.constant_label
#print axioms Deriv.positive
