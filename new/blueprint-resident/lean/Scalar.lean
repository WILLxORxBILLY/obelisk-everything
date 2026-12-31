import Twins
namespace Resident.Scalar
open Twins
set_option autoImplicit false
set_option maxHeartbeats 40000000

/-- A is a 3-subset in the six-place reference chart. -/
def labels : List Nat := (List.range 64).filter (fun a =>
    ((List.range 6).filter (fun i => a.testBit i)).length == 3)
def evenPart (a x : Nat) :=
  (a &&& x) ^^^ (if dot G6 a x then a else 0)
def detect (a x y z : Nat) :=
  let u := evenPart a x
  let v := evenPart (63 ^^^ a) x
  (dot G6 u y && dot G6 v z) ^^ (dot G6 v y && dot G6 u z)
def ambient (a x y z : Nat) :=
  detect a (mapRows G6 x) (mapRows G6 y) (mapRows G6 z)

theorem allTwenty : labels.length = 20 := by decide +kernel

theorem opposite :
    labels.all (fun a => detect a 3 4 8 ^^ detect a 21 3 12) := by decide +kernel

theorem positivePair :
    labels.all (fun a => ambient a 18 12 33 ^^ ambient a 12 32 16) := by decide +kernel

theorem ordinaryPins :
    [11,52].all (fun a => G6.all (fun x =>
        (evenPart a x == 0) || (evenPart (63 ^^^ a) x == 0))) := by decide +kernel

theorem everyLaunchMisses :
    (List.range 64).all (fun x => labels.any (fun a => evenPart a x == 0)) := by
  decide +kernel

theorem noOddFailure (a x y z : Nat) (h : evenPart a x = 0 ∨ evenPart (63 ^^^ a) x = 0) :
    detect a x y z = false := by
  have hz : ∀ r q, dot r 0 q = false := by
    intro r q
    induction r generalizing q with
    | nil => rfl
    | cons v vs ih =>
      rw [dot]
      change (false && _ ^^ dot vs 0 _) = _
      rw [ih]
      rfl
  rcases h with h | h <;> simp [detect,h,hz]
#print axioms everyLaunchMisses
#print axioms allTwenty
#print axioms opposite
#print axioms positivePair
#print axioms ordinaryPins
#print axioms noOddFailure
end Resident.Scalar
