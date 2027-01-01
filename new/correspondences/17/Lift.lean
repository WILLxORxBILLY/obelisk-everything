import Std
namespace Lift

-- Binary central signs. On two hits, the commutation cost cancels the square.
theorem lift_cancel (a b s t : Bool) :
    (((s ^^ t) ^^ (a && b)) ^^ (a && b)) = (s ^^ t) := by
  cases a <;> cases b <;> cases s <;> cases t <;> decide

theorem pulse (p q twistP twistQ : Bool) :
    (((p ^^ (p ^^ twistP)) ^^ (q ^^ twistQ)) ^^ q) = (twistP ^^ twistQ) := by
  cases p <;> cases q <;> cases twistP <;> cases twistQ <;> decide

-- Initial comparisons 1001. Earlier operands contribute cross-pairings.
theorem positive :
    [true, false ^^ true, (false ^^ true) ^^ false,
      ((true ^^ false) ^^ true) ^^ true] = [true,true,true,true] := by decide

theorem two_lifts (z w : Nat → Bool)
    (h : ∀ i, (z (i+1) ^^ z i) = (w (i+1) ^^ w i)) :
    ∀ i, (z i ^^ w i) = (z 0 ^^ w 0) := by
  intro i
  induction i with
  | zero => rfl
  | succ i ih =>
    rw [← ih]
    have e := h i
    revert e
    generalize z (i+1) = a
    generalize w (i+1) = b
    generalize z i = c
    generalize w i = d
    cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem obstruction (u v : Bool) : ((u ^^ v) = false) ↔ u = v := by
  cases u <;> cases v <;> decide

theorem plane (g a b : Bool) :
    (((g ^^ (g ^^ a)) ^^ (g ^^ b)) ^^ ((g ^^ a) ^^ b)) = false := by
  cases g <;> cases a <;> cases b <;> decide

theorem span_price (M b : Nat) (h : 2*b ≤ M) (k : 2 ≤ b) :
    4*(M-2*b)+8*(b-1) = 4*M-8 := by omega

theorem minimum_bill (n small large : Nat)
    (r : n ≤ small + large) (t : 7 ≤ large) :
    4*n + 28 ≤ 4*small + 8*large := by omega

theorem query_price (base extra queries : Nat)
    (h : base + extra ≤ queries) (b : 4 ≤ base) (e : 3 ≤ extra) :
    7 ≤ queries := by omega

#print axioms lift_cancel
#print axioms pulse
#print axioms positive
#print axioms two_lifts
#print axioms obstruction
#print axioms plane
#print axioms span_price
#print axioms minimum_bill
#print axioms query_price
end Lift
