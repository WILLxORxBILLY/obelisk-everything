import Remembers
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Visibility OwnState Activity Encounter
open Witness Enact Deriv
namespace Pairs
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {x y a b z w : P n} {U V : P n → P n}
local notation "B" => pairD D
local infixl:65 " +ₒ " => otherProfile
local notation "T" => turnProfile D
local notation "F" => produceProfile D
local notation "Z" => (fun _ : Fin n => false)

-- Repeated calls of one and the same existing production.
def repeatProd (a x : P n) : Nat → P n
  | 0 => x
  | k+1 => F a (repeatProd a x k)

include sym diag
theorem silent_actor (e : B w a = false) (k : Nat) :
    B w (repeatProd D a a k) = false := by
  cases k with
  | zero => exact e
  | succ k =>
    have base : repeatProd D a a (k+1) = Z := by
      induction k with
      | zero => simp [repeatProd,produceProfile,pairD_self D sym diag]
      | succ k ih => rw [repeatProd,ih];simp [produceProfile,zero_read]
    rw [base,zero_read]

theorem positive_track (p : B a b = true) (e : B w a = false) (h : B w b = true)
    (k : Nat) :
    B a (repeatProd D a b k) = true ∧ B w (repeatProd D a b k) = true := by
  induction k with
  | zero => exact ⟨p,h⟩
  | succ k ih =>
    rw [repeatProd,produceProfile,ite_eq_left ih.1,Routing.addR,Routing.addR,
      pairD_self D sym diag,e,ih.1,ih.2]
    exact ⟨rfl,rfl⟩

theorem thin_forever (p : B a b = true) (e : B w a = false) (h : B w b = true)
    (k : Nat) :
    B w (repeatProd D a a k +ₒ repeatProd D a b k) = true ∧
    B w (repeatProd D a a (k+1) +ₒ repeatProd D a b (k+1)) = true ∧
    B (repeatProd D a a (k+1)) (repeatProd D a b (k+1)) = false := by
  have first (j : Nat) : B w (repeatProd D a a j +ₒ repeatProd D a b j) = true := by
    rw [Routing.addR,silent_actor D sym diag e,(positive_track D sym diag p e h j).2]
    rfl
  refine ⟨first k,first (k+1),?_⟩
  have zero : repeatProd D a a (k+1) = Z := by
    induction k with
    | zero => simp [repeatProd,produceProfile,pairD_self D sym diag]
    | succ k ih => rw [repeatProd,ih];simp [produceProfile,zero_read]
  rw [zero,pairD_symm D sym,zero_read]

end Pairs
#print axioms Pairs.silent_actor
#print axioms Pairs.positive_track
#print axioms Pairs.thin_forever
