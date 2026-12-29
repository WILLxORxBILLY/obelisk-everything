import Completion
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Visibility OwnState Activity Encounter
open Witness
namespace Enact
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {S : P n → Prop} {x y a b z w : P n}
local notation "B" => pairD D
local infixl:65 " +ₒ " => otherProfile
local notation "T" => turnProfile D
local notation "F" => produceProfile D
local notation "Z" => (fun _ : Fin n => false)

variable {U V : P n → P n}
-- One specified observation of a transformation. F21 allows other views.
def Reads (z : P n) (U : P n → P n) := ∀ w, B w (U w) = B z w


include sym diag
theorem single (z : P n) : Reads D z (T z) := by
  intro w
  cases h : B z w <;> simp [turnProfile,h,Routing.addR,pairD_self D sym diag,
    pairD_symm D sym w z]

theorem defect (x y w : P n) :
    B w (Witness.two D x y w) = (B (x +ₒ y) w ^^ (B x y && B x w && B y w)) := by
  cases g : B x y <;> cases h : B x w <;> cases i : B y w <;>
    simp [Witness.two,turnProfile,Routing.addR,Routing.add,pairD_symm D sym y x,
      pairD_symm D sym w x,pairD_symm D sym w y,pairD_self D sym diag,g,h,i]

theorem reads_iff : Reads D (x +ₒ y) (Witness.two D x y) ↔ B x y = false := by
  constructor
  · intro f
    apply Bool.eq_false_iff.mpr
    intro h
    have k := f (x +ₒ y)
    rw [defect D sym diag,pairD_self D sym diag,Routing.addR,Routing.addR,
        pairD_self D sym diag,pairD_self D sym diag,pairD_symm D sym y x,h] at k
    contradiction
  · exact fun h t => trace_bit D sym diag h

-- A retained common parent is a one-bit test on ANY external witness.
omit diag in
theorem parent_read (s : B x y = false) (l : B a x = true) (r : B a y = true)
    (w : P n) :
    B a (T (x +ₒ y) w) = B a w ∧
    B a (Witness.two D x y w) = (B a w ^^ B (x +ₒ y) w) := by
  have z : B a (x +ₒ y) = false := by rw [Routing.addR,l,r];rfl
  have j := (pairD_symm D sym y x).trans s
  constructor
  · exact joint D z
  · cases h : B x w <;> cases g : B y w <;> cases m : B a w <;>
      simp [Witness.two,turnProfile,Routing.add,Routing.addR,l,r,j,h,g,m]

omit diag in
theorem two_maps (s : B x y = false) (l : B a x = true) (r : B a y = true)
    (p : B (x +ₒ y) w = true) :
    ¬ Row D (T (x +ₒ y) w) (Witness.two D x y w) := by
  obtain ⟨j,k⟩ := parent_read D sym s l r w
  intro f
  have g := f a
  rw [j,k,p] at g
  cases h : B a w <;> simp [h] at g

-- The self-read of a comparison-preserving map is a linear profile
-- only when the entire displacement space is mutually silent.
omit diag in
theorem silent_image (k : Keeps D U) (r : Reads D z U) (x y : P n) :
    B (delta U x) (delta U y) = false := by
  rw [Geometry.polar D sym k,r,r,r,Routing.addR,Bool.xor_self]

omit diag in
theorem adjoint (k : Keeps D U) (r : Reads D z U) (x y : P n) :
    B (U x) y = B x (U y) := by
  have t := silent_image D sym k r x y
  rw [delta,delta,Routing.add,Routing.addR,Routing.addR,k] at t
  revert t
  cases B x y <;> cases B (U x) y <;> cases B x (U y) <;> decide

omit diag in
theorem involution (k : Keeps D U) (r : Reads D z U) (x : P n) :
    Row D (U (U x)) x := by
  intro a
  rw [← adjoint D sym k r,k]

end Enact
#print axioms Enact.single
#print axioms Enact.defect
#print axioms Enact.reads_iff
#print axioms Enact.parent_read
#print axioms Enact.two_maps
#print axioms Enact.silent_image
#print axioms Enact.adjoint
#print axioms Enact.involution
