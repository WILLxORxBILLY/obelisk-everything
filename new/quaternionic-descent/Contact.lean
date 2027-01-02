import Std

/-! Denominator-cleared bounds for the first missed contact.
The equality of the two physical record laws is established in CONTACT.md. -/
namespace Contact

-- Y = +1 on passes. score is a subprobability on the missed alternative.
theorem missCap (mass pass score : Nat)
    (signed : 2*pass = mass+score) (blind : 120*score ≤ mass) :
    240*pass ≤ 121*mass := by omega

theorem singleCap (mass pass score : Nat)
    (signed : 2*pass = mass+score) (blind : 240*score ≤ 121*mass) :
    480*pass ≤ 361*mass := by omega

theorem complete (mass allReached pass passMiss : Nat)
    (h : allReached ≤ mass)
    (p : pass ≤ allReached + passMiss)
    (m : 240*passMiss ≤ 121*(mass-allReached)) :
    240*pass ≤ 121*mass+119*allReached := by omega

-- The exponential test factor, t=u/v. No independence of the flags.
theorem factor (m p : Nat) (h : 240*p ≤ 121*m) (u v : Nat) (b : u ≤ v) :
    240 * ((v-u)*p + u*m) ≤ (121*v+119*u)*m := by
  have h' := Nat.mul_le_mul_left (v-u) h
  rw [Nat.mul_left_comm, Nat.mul_left_comm (v-u) 121] at h'
  have hv : 121*v+119*u = 121*(v-u)+240*u := by omega
  rw [hv, Nat.mul_add, Nat.add_mul, Nat.mul_assoc, Nat.mul_assoc]
  exact Nat.add_le_add h' (Nat.le_refl _)

theorem thresholds :
    20*121^5 < 240^5 ∧ 20*121^4 > 240^4 ∧
    20*361^11 < 480^11 ∧ 20*361^10 > 480^10 := by decide

#print axioms missCap
#print axioms singleCap
#print axioms complete
#print axioms factor
#print axioms thresholds
end Contact
