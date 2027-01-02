-- Homogeneous bounds. Inputs are squared coordinate weights in arbitrary integer units.
theorem margin (a b c d e f g h i j : Nat)
    (ha : b ≤ a) (hc : c ≤ b) (hd : d ≤ b) (he : e ≤ b)
    (hg : f ≤ g) (hh : f ≤ h) (hi : f ≤ i) (hj : f ≤ j) :
    8*((a+b+c+d+e)*(f+g+h+i+j)) ≤ 25*((a+b)*(g+h+i+j)) := by
  have l : 2*(a+b+c+d+e) ≤ 5*(a+b) := by omega
  have r : 4*(f+g+h+i+j) ≤ 5*(g+h+i+j) := by omega
  have k := Nat.mul_le_mul l r
  rw [Nat.mul_mul_mul_comm 2 _ 4 _, Nat.mul_mul_mul_comm 5 _ 5 _] at k
  exact k

def diffPair (x y : Fin 9) : Bool := x.val / 3 != y.val / 3 && x.val % 3 != y.val % 3

set_option maxHeartbeats 4000000 in
theorem twoOmitted : ∀ a b c d : Fin 9, a < b → b < c → c < d →
    (diffPair a b || diffPair a c || diffPair a d || diffPair b c ||
      diffPair b d || diffPair c d) = true := by decide +kernel

#print axioms margin
#print axioms twoOmitted
