import Std

namespace Direct29
-- At most e new disagreements and at most e+f lost disagreements.
theorem membership (member : Bool) (d raw seen e f : Nat)
    (hin : member = true → raw = 0) (hout : member = false → d ≤ raw)
    (up : seen ≤ raw+e) (down : raw ≤ seen+e+f) (rad : e+e+f < d) :
    member = true ↔ seen ≤ e := by
  cases member <;> simp_all <;> omega

-- Each hit on the character difference contributes +2 to the margin.
-- An error can reverse or remove a contribution. All erasures remove it.
theorem margin (correct wrong lost d e f : Nat)
    (hits : d ≤ correct+wrong+lost)
    (budget : wrong+lost ≤ e+f) (err : wrong ≤ e)
    (rad : e+e+f < d) : e+e+f+correct ≥ d+wrong ∧ wrong < correct := by
  omega

-- Boolean accumulator used for Vote.obl.
theorem next (a b x : Bool) (h : b = true → a = true) :
    ((a ^^ x) ^^ (a && x)) = (a || x) ∧
    (b ^^ ((a ^^ b) && x)) = (b || (a && x)) := by
  cases a <;> cases b <;> cases x <;> simp_all

end Direct29
#print axioms Direct29.membership
#print axioms Direct29.margin
#print axioms Direct29.next
