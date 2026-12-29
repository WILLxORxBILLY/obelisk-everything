import SilentWalk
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

-- The same pair of turns as in Witness.shear, now on arbitrary inputs.
-- Neither actor disturbs the other actor's reading.
theorem joint (m : B a b = false) :
    B a (T b w) = B a w := by
  cases e : B b w <;> simp [turnProfile,e,Routing.addR,m]

include sym in
theorem switch (r : Rad D S z) (m : S b) (p : B z w = true)
    (h : B x b = true) :
    B z (w +ₒ b) = true ∧ B x (w +ₒ b) ≠ B x w := by
  have u : B b z = false := r.2 b m
  have g : B z b = false := (pairD_symm D sym z b).trans u
  rw [Routing.addR,p,g,Routing.addR,h]
  cases B x w <;> decide

theorem only_one (p : B (x +ₒ y) w = true) :
    B y w = !(B x w) := by
  rw [Routing.add] at p
  cases i : B x w <;> cases j : B y w <;> simp_all

include sym
theorem choose_hit (k : B x y = false) (p : B (x +ₒ y) w = true) :
    T y (T x w) = (if B x w then F x w else F y w) ∧
    T x (T y w) = (if B x w then F x w else F y w) ∧
    F y (F x w) = Z := by
  have l := (pairD_symm D sym y x).trans k
  have f := only_one D p
  cases i : B x w <;>
    simp [turnProfile,produceProfile,Routing.addR,zero_read,i,f,k,l,Activity.comm w x,Activity.comm w y]

include diag
theorem quiet_twins (r : Rad D S (x +ₒ y)) (m : S x) :
    B x y = false := (final_join D sym diag r m).1

-- Dictionary specialization of TraceReading.silent_pair_is_a_then_c.
theorem trace_bit (k : B x y = false) :
    B w (T y (T x w)) = B (x +ₒ y) w := by
  have j := (pairD_symm D sym y x).trans k
  have i := pairD_symm D sym w x
  have h := pairD_symm D sym w y
  cases a : B x w <;> cases b : B y w <;>
    simp [turnProfile,Routing.addR,Routing.add,j,i,h,a,b,pairD_self D sym diag]

end Witness
#print axioms Witness.joint
#print axioms Witness.switch
#print axioms Witness.only_one
#print axioms Witness.choose_hit
#print axioms Witness.quiet_twins
#print axioms Witness.trace_bit
